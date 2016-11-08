From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unfree licenses are not marked as unfree
Date: Tue, 08 Nov 2016 16:52:55 +0000
Message-ID: <20256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20256
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As far as I understand, one needs to specify explicitly

    free = false;

in a license definition to mark it as non-free.

A few of the licenses listed in `stdenv.lib.licenses` are marked that way (example: `amazonsl`, `epson`, `geogebra` and of course `unfree`). However, lots of licenses which are not free, nor open source, by any standard do not bear such marking and can thus be wrongly interpreted as free (example: `cc-by-nc-sa-20`, `cc-by-nc-sa-25`, `cc-by-nc-sa-30`, `cc-by-nc-sa-40`, `cc-by-nd-30`, `inria`).

This is especially unfair because `inria` ([INRIA Non-Commercial License Agreement](http://compcert.inria.fr/doc/LICENSE), which is actually the license of CompCert) is no better than [the license of GeoGebra](https://www.geogebra.org/license) for instance. Why would the users of one be hindered by the added complexity of installing non-free software with Nix and the users of the other would not?

A quick fix would be of course to add `free = false;` to these licenses and I volunteer to do that if it's considered to be the right solution. However, I also think that this issue is strongly linked to #18557, as the lack of documentation for what free/unfree is supposed to mean and how to specify that a license is not free is probably at the heart of the problem.

The other general issue might actually be in the terminology. Is free the right word? It seems that it is used instead to mean "OK to build on Hydra" (as in `unfreeRedistributableFirmware`). Maybe a specific, separate attribute should be created for this and `free` be reserved for what it actually means (provided that a definition is chosen: it could be FSF's, it could be Debian's).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20256
