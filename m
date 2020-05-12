From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helmsman: init at 3.3.0
Date: Tue, 12 May 2020 18:28:06 +0000
Message-ID: <86328.rc423945383@nixpkgs.nixlore.dev>
In-Reply-To: <86328.patch.2f498860b56f@nixpkgs.nixlore.dev>
References: <86328@nixpkgs.nixlore.dev> <86328.patch.2f498860b56f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86328#discussion_r423945383
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helmsman/default.nix b/pkgs/applications/networking/cluster/helmsman/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  modSha256 = "19qdrrwmjc32nw8m0zi251z32wqj2d956wgd1dkcvx1x0n4p435g";
> +
> +  meta = {
> +    description = "Helm Charts (k8s applications) as Code tool";
> +    homepage = "https://github.com/Praqma/helmsman";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ lynty ];
> +    platforms = lib.platforms.unix;

just to make it a little more concise
```suggestion
  meta = with lib; {
    description = "Helm Charts (k8s applications) as Code tool";
    homepage = "https://github.com/Praqma/helmsman";
    license = licenses.mit;
    maintainers = with maintainers; [ lynty ];
    platforms = platforms.unix;
```
