From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] patchShebangs and cross: what tools to use?
Date: Wed, 17 Jan 2018 09:34:59 +0000
Message-ID: <33956.c358248314@nixpkgs.nixlore.dev>
In-Reply-To: <33956@nixpkgs.nixlore.dev>
References: <33956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33956#issuecomment-358248314
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is, since we're supposedly generating outputs to run on "host" then there's no reason for any of the outputs to contain references to build packages.

> Regarding your example--I know right now there certainly /are/ lots of references to build packages but that seems like a failure of our input categorization: If we want scripts we can run on buildPlatform they really need to be built by a stdenv where hostPlatform matches our current buildPlatform.
(buildPackages vs nativeBuildInputs change other details but in this regard are the same)

But all of these are not a failure on nixpkgs side - that's just how the upstream project works.

> In a way I'm asking what exactly is the purpose of cross-compilation: is it to produce outputs for further cross-compilation? Or is it to produce outputs meant for hostPlatform? Right now (as in your example, among many others) we're doing a blend of both in what appears to be a somewhat ad-hoc manner.

 For the kernel example, you can't get rid of this without massively patching the kernel build system.

I would say it's a per-output property: `.dev` contains outputs for further cross-compilation and all the rest are outputs meant for hostPlatform.
