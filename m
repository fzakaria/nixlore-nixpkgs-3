From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: 3.4.43.1 -> 3.4.44.0
Date: Sat, 02 Jan 2027 12:42:54 +0000
Message-ID: <609807.rc5122412297@nixpkgs.nixlore.dev>
In-Reply-To: <609807.patch.2b00ad5a9ce2@nixpkgs.nixlore.dev>
References: <609807@nixpkgs.nixlore.dev> <609807.patch.2b00ad5a9ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609807#discussion_r5122412297
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102124254.sHv3eF5Ul9DLJgmbMuAz_tl_SSMI44HLd6wuDvM9obs@z>

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -73,7 +84,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    gradleUpdateTask = "${finalAttrs.gradleBuildTask} test";
>  
>    gradleFlags = [
> -    "-Dorg.gradle.java.home=${jdk17_headless.home}"
> +    # the tests render text, which the headless JDK can't do

A bit of a nit, but the comment justifies the change, not the code. So let's move it to the commit message.
