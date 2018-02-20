From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add "dm-snapshot" to kernelModules?
Date: Tue, 20 Feb 2018 18:14:00 +0000
Message-ID: <33646.c367068008@nixpkgs.nixlore.dev>
In-Reply-To: <33646@nixpkgs.nixlore.dev>
References: <33646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33646#issuecomment-367068008
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that adding `boot.initrd.kernelModules = [ "dm-snapshot" ]` solved the issue. I also tried `boot.kernelModules = [ "dm-snapshot" ]` and `boot.initrd.availableKernelModules = [ "dm-snapshot" ]` but they didn't help. I would like to see this option added by default (when LVM detected?) so users wouldn't so easily make their systems unbootable.
