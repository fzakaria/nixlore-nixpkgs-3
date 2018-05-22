From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] invoice2data: init at 0.2.93
Date: Tue, 22 May 2018 21:37:29 +0000
Message-ID: <40925.c391149110@nixpkgs.nixlore.dev>
In-Reply-To: <40925@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925#issuecomment-391149110
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [invoice2data/input](https://github.com/invoice-x/invoice2data/tree/d9af83d75c02bed90038c21eb5c8aa2f2e0a1288/invoice2data/input), valid input readers are one of `tesseract`, `pdftotext` and `pdfminer` - the first two rely on `tesseract`, `convert` and `pdftotext` being in `$PATH`, and I'm not sure how `pdfminer` should even work, given the code there tries to import a `pdfminer` python module which is not specified in its dependencies.

I'd suggest to either prefix `$PATH` in the wrapper to contain these two binaries, or patch the src to set the path there explicitly. Maybe it's less hary to go with the first option.

Any idea how `pdfminer` is supposed to work?
