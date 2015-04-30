From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brother MFC7860DW cups lpr wrapper drivers.
Date: Thu, 30 Apr 2015 11:57:50 +0000
Message-ID: <7596.c97748339@nixpkgs.nixlore.dev>
In-Reply-To: <7596@nixpkgs.nixlore.dev>
References: <7596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7596#issuecomment-97748339
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes indeed, the generic lpr / cup wrapper are:

```
brgenml1lpr = callPackage ../misc/cups/drivers/brgenml1lpr {};
brgenml1cupswrapper = callPackage ../misc/cups/drivers/brgenml1cupswrapper {};
```

while the specific ones are:

```
cupswrapperMFC7860DW = callPackage ../misc/cups/drivers/cupswrapperMFC7860DW {};
brmfc7860dwcups = callPackage ../misc/cups/drivers/brmfc7860dwcups {};
mfc7860dwlpr = callPackage ../misc/cups/drivers/mfc7860dwlpr {};
```

where `cupswrapperMFC7860DW` seems to be literally a prebuilt version of `brmfc7860dwcups`.

The generic version seem to work pretty much as well as the specific ones. Maybe the added
value of the specific one is their cups filters. 

It was unclear to me what was the policy
about printer drivers on nix. So I though maybe these could be pretty good examples
for other people adding their own brother specific drivers.

There is however some more work to do for patching binary embedded file paths (highlighted
in comments) which wasn't clear to me how that could be achieved as the nix path 
are often longer than the embedded ones. There is a source version for both the 
generic / specific cup wrappers so that leave only the lpr driver where brother seems 
adamant keeping their stuff closed source.
