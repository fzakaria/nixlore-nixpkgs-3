From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers can depend on arbitrary systemd services
Date: Mon, 24 Aug 2020 13:05:52 +0000
Message-ID: <82102.c679114251@nixpkgs.nixlore.dev>
In-Reply-To: <82102@nixpkgs.nixlore.dev>
References: <82102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82102#issuecomment-679114251
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait they already are, never mind. But then you can just do this instead:
```nix
{
  systemd.services.docker-foo.after = [ "docker-bar.service" ];
}
```

Same for `requires`. No need for an additional option.

I now see that the problem with this is that this might change from `docker` to `podman` in the future, but then I propose this change:
```diff
diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index a46dd65eb49..894d9f8a784 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -310,7 +310,7 @@ in {
 
   config = lib.mkIf (cfg.containers != {}) (lib.mkMerge [
     {
-      systemd.services = mapAttrs' (n: v: nameValuePair "${cfg.backend}-${n}" (mkService n v)) cfg.containers;
+      systemd.services = mapAttrs' (n: v: nameValuePair "oci-${n}" (mkService n v)) cfg.containers;
     }
     (lib.mkIf (cfg.backend == "podman") {
       virtualisation.podman.enable = true;
```

Then you can do
```nix
{
  systemd.services.oci-foo.after = [ "oci-bar.service" ];
}
```

Without worrying about changing backends.
