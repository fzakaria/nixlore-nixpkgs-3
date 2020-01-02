From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TeXLive 2019 .enc vs. pdftex.map inconsistency with ebgaramond
Date: Thu, 02 Jan 2020 15:49:04 +0000
Message-ID: <76826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76826
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The .enc files distributed with the ebgaramond package are inconsistent with those mentioned in `pdftex.map`.

**To Reproduce**
Steps to reproduce the behavior:
1. pdflatex this:

    \documentclass{article}

    \usepackage{ebgaramond}

    \begin{document}
    foo
    \end{document}

**Expected behavior**
Produces PDF output.

**Screenshots**
Instead produces:

    !pdfTeX error: /Users/sperber/.nix-profile/bin/pdflatex (file ebgm_nxqm35.enc): cannot open encoding file for reading
     ==> Fatal error occurred, no output PDF file produced!

**Additional context**

In today's Nix packages from Git.

The `ebgm_nxqm35.enc` file is mentioned in `pdftex.map`:

    EBGaramond-Bold-osf-ot1 EBGaramond-Bold " AutoEnc_nxqm357krn5asjgj4l52s7fwme ReEncodeFont " <[ebgm_nxqm35.enc <EBGaramond-Bold.pfb

However, `EBGaramond.map` has this:

    EBGaramond-Bold-osf-ot1 EBGaramond-Bold "AutoEnc_fc2mbn3xtktdfxsxdv3khcb5dh ReEncodeFont" <[ebgm_fc2mbn.enc <EBGaramond-Bold.pfb

I'd be happy to help formulate a patch here, but need handholding as to where to start looking how `pdftex.map` is generated.

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.2.0, macOS 10.15.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(sperber): `"nixpkgs-16.03pre70724.d4bebcb"`
 - nixpkgs: `/Users/sperber/build/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76826
