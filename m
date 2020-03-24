From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tut: init at 0.0.2
Date: Tue, 24 Mar 2020 17:31:52 +0000
Message-ID: <83299.rc397336611@nixpkgs.nixlore.dev>
In-Reply-To: <83299.patch.4a464a58db0c@nixpkgs.nixlore.dev>
References: <83299@nixpkgs.nixlore.dev> <83299.patch.4a464a58db0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83299#discussion_r397336611
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tut/default.nix b/pkgs/applications/misc/tut/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:

You will want to use `buildGoModule`

```
{ stdenv, buildGoModule, fetchFromGitHub }:

buildGoModule rec {
  pname = "tut";
  version = "0.0.2";

  src = fetchFromGitHub {
    owner = "RasmusLindroth";
    repo = pname;
    rev = version;
    sha256 = "0c44mgkmjnfpf06cj63i6mscxcsm5cipm0l4n6pjxhc7k3qhgsfw";
  };

  modSha256 = "02xwf4l7860mfdbk8jikpf2g4p5ck760qnv1ka4qhxzizqqgcizv";

  meta = with stdenv.lib; {
    description = "TUI for Mastodon";
    homepage = "https://github.com/RasmusLindroth/tut";
    license = licenses.mit;
    maintainers = [ maintainers.matthiasbeyer ];
    platforms = platforms.unix;
  };
}
```
