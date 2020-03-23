From: "basilgood" <basilgood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlassian-jira: 8.7.1 -> 8.8.0
Date: Mon, 23 Mar 2020 03:29:48 +0000
Message-ID: <83014.rc396197246@nixpkgs.nixlore.dev>
In-Reply-To: <83014.rc396116695@nixpkgs.nixlore.dev>
References: <83014@nixpkgs.nixlore.dev> <83014.rc396116695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83014#discussion_r396197246
X-GitHub-Login: basilgood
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

Thank you for the review. 
I'm sorry to have wasted your time. 
I made a mistake.
I'll be back with a good job.
