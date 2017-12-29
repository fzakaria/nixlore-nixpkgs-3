From: "fasheng" <fasheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: optional NetworkManager dnsmasq integration
Date: Fri, 29 Dec 2017 14:39:32 +0000
Message-ID: <25337.c354454006@nixpkgs.nixlore.dev>
In-Reply-To: <25337@nixpkgs.nixlore.dev>
References: <25337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25337#issuecomment-354454006
X-GitHub-Login: fasheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, some users like me just want disable NetworkManager's builtin dns operations with config `dns=none` in NetworkManager.conf. But looks this commit make it impossible ;(

So how about revert to the old option style like https://github.com/NixOS/nixpkgs/pull/15560 did?
```diff
+      dns = mkOption {
+        type = types.enum [ "default" "dnsmasq" "none" ];
+        default = "default";
+        description = ''
+          Set the DNS (resolv.conf) processing mode.
+        '';
+      };
```

By the way, NetworkManager in NixOS use builtin dnsmasq with argument `--conf-dir=/etc/NetworkManager/dnsmasq.d` that most distros did, hope this will be improved so user could customize the builtin dnsmasq.
