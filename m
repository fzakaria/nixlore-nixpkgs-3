From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use zstd for ISO and SD images
Date: Sun, 14 Jun 2020 18:56:09 +0000
Message-ID: <85947.rc439857970@nixpkgs.nixlore.dev>
In-Reply-To: <85947.patch.99f4ca8bf89d@nixpkgs.nixlore.dev>
References: <85947@nixpkgs.nixlore.dev> <85947.patch.99f4ca8bf89d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85947#discussion_r439857970
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -277,6 +277,9 @@ environment.systemPackages = [
>    <title>Other Notable Changes</title>
> 
>    <itemizedlist>
> +   <listitem>
> +     <para>SD and ISO images are now compressed by default using <literal>zstd</literal>.</para>

This is wrong, only the SD image is now compressed by default using `zstd`.

The ISO image needs to be configured to be compressed to be compressed, and *then* it would now be `zstd`.
