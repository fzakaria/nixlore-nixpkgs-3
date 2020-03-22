From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlassian-jira: 8.7.1 -> 8.8.0
Date: Sun, 22 Mar 2020 17:01:32 +0000
Message-ID: <83014.rc396116695@nixpkgs.nixlore.dev>
In-Reply-To: <83014.patch.097479d0f3bf@nixpkgs.nixlore.dev>
References: <83014@nixpkgs.nixlore.dev> <83014.patch.097479d0f3bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83014#discussion_r396116695
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/atlassian/jira.nix b/pkgs/servers/atlassian/jira.nix
> @@ -30,6 +36,9 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      cp -rva . $out
> +    for f in $out/bin/*.sh; do
> +      wrapProgram $f --prefix PATH : ${stdenv.lib.makeBinPath [ gawk ]}
> +    done

The wrapping seems to be interfering with starting jira in my test deployment, both with openjdk and oraclejdk. How did you test this?
