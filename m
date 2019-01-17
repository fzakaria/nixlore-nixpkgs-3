From: "msuperdock" <msuperdock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brother HL-L2390 prints as if set to A4 when set to letter
Date: Thu, 17 Jan 2019 00:11:24 +0000
Message-ID: <53027.c454992622@nixpkgs.nixlore.dev>
In-Reply-To: <53027@nixpkgs.nixlore.dev>
References: <53027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53027#issuecomment-454992622
X-GitHub-Login: msuperdock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu:

I tried using `lpd -o media=letter` as you suggested, using my original file with the `sed` line removed, and the printer printed as if set to A4, just as it had originally.

I also tried the `BR_PRT_PATH` adjustment you suggested (by manually removing the `~` from my derivation above), but with that change, my printer did not respond to sending jobs via `lpr` at all--the CUPS administration page continued to show "Idle" despite sending a job several times.

I think the real issue here is that _any_ options provided are ignored. At least, `media=letter` seems to be ignored, and setting two-sided printing seems to be ignored also (by using `-o sides=two-sided-long-edge`). This applies both to options provided to `lpr` at the command line and to options set on the CUPS default settings page. (Note that the CUPS default settings are listed in the same format as `lpr` options.) So, I now think all of the settings I'm providing to CUPS or lpr are being ignored.

So for now, I can get correct letter-size printing using the `sed` fix mentioned above. But I am unable to print two-sided, and I think a more general fix is needed.
