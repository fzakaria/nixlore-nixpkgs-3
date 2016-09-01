From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Geogebra source tarball is only available for a few weeks after release
Date: Thu, 01 Sep 2016 21:08:05 +0000
Message-ID: <18165.c244212894@nixpkgs.nixlore.dev>
In-Reply-To: <18165@nixpkgs.nixlore.dev>
References: <18165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18165#issuecomment-244212894
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see now that the geogebra package is explicitly excluded from Hydra builds. The geogebra license is marked as unfree, which I expect would exclude it from the Hydra jobset anyway. I'm afraid this means the package won't be covered by the automatic tarball mirroring mechanism.

You could ask somebody with access to the S3 infrastructure to do a manual upload to the mirror, though I'm unsure if that's really a good use of their (very limited) time.

More realistically, you can 1) advocate for changes that would alllow the package to be included in the automatic mirroring set; 2) petition upstream to provide long-term urls; 3) be vigilant about updating the version in Nixpkgs.

I'm sure this isn't the answer you're looking for. When upstream refuses to host older versions and also decide to make mirroring difficult users suffer.
