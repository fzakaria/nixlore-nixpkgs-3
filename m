From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ariang: init at 1.1.3
Date: Wed, 28 Aug 2019 22:39:00 +0000
Message-ID: <67616.rc318821641@nixpkgs.nixlore.dev>
In-Reply-To: <67616.patch.a295a5c85a72@nixpkgs.nixlore.dev>
References: <67616@nixpkgs.nixlore.dev> <67616.patch.a295a5c85a72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67616#discussion_r318821641
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/ariang/default.nix b/pkgs/servers/web-apps/ariang/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/mayswind/AriaNg/releases/download/${version}/AriaNg-${version}.zip";
> +    sha256 = "1hc6hz6a4l4qc8hgq08ihdcba8dkjki4cxc2kx22fy6dd67997f9";
> +  };
> +  sourceRoot = ".";
> +  buildInputs = [ unzip ];
> +
> +  installPhase = ''

Since you're just fetching a zip, i would convert this over to a fetchzip derivation such as:

```
{ lib, fetchzip }:

let
  version = "1.1.3";
in
fetchzip rec {
  name = "ariang-${version}";

  url = "https://github.com/mayswind/AriaNg/releases/download/${version}/AriaNg-${version}.zip";
  sha256 = "0s9wmrq2fv1bf5ngw8w9ld1q8i3s07rsq8qm102z6jvxpjm9bl1v";

  meta = with lib; {
    description = "Modern web frontend making aria2 easier to use";
    license = licenses.mit;
    homepage = "http://ariang.mayswind.net/";
    maintainers = with maintainers; [ dawidsowa ];
  };
}
```
the real savings is in the closure size:
```
$ nix path-info -Sh ./results/ariang
/nix/store/3pq759vrz0lng62r95c57f5jcsiqqm2s-ariang-1.1.3         220.2M
$ nix path-info -Sh ./result
/nix/store/nxmk3ibd4dmqy9h8chp0hqrqpcq11n0s-ariang-1.1.3           2.5M
```
