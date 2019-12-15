From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.pdfminer: 20181108 -> 20191020
Date: Sun, 15 Dec 2019 23:21:31 +0000
Message-ID: <75725.r332295379@nixpkgs.nixlore.dev>
In-Reply-To: <75725@nixpkgs.nixlore.dev>
References: <75725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75725#pullrequestreview-332295379
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's a regression in ocrmpdf, since it's outside python-modules you can either add an override to the python package set which freezes the version to the previous version of pdfminer, or overwrite the version bounds they specify in install_requires.

Bumping the ocrmypdf package may also work.

I just don't want to commit this while it may cause a regression.
```
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/8hand4jsabyfw4y9sz2ng041hyyjpgbh-ocrmypdf-9.0.3.drv' failed with exit code 1; last 10 log lines:
  /build/source/dist /build/source
  Processing ./ocrmypdf-9.0.3-py35-none-any.whl
  Requirement already satisfied: reportlab>=3.3.0 in /nix/store/6724c2h0lzwy0w994kbmfszafp4h6mcd-python3.7-reportlab-3.5.32/lib/python3.7/site-packages (from ocrmypdf==9.0.3) (3.5.32)
  Requirement already satisfied: img2pdf<0.4,>=0.3.0 in /nix/store/f4s7323l8463k8gl39p0p1whxxvk31ly-img2pdf-0.3.3/lib/python3.7/site-packages (from ocrmypdf==9.0.3) (0.3.3)
  Requirement already satisfied: chardet<4,>=3.0.4 in /nix/store/xjs7jsal89nx0s8idwzxaa32j3x9475s-python3.7-chardet-3.0.4/lib/python3.7/site-packages (from ocrmypdf==9.0.3) (3.0.4)
  Requirement already satisfied: pikepdf<2,>=1.6.0 in /nix/store/xwl2p22v8i171aamnxx6h41267zcqwix-python3.7-pikepdf-1.8.0/lib/python3.7/site-packages (from ocrmypdf==9.0.3) (1.8.0)
  Requirement already satisfied: cffi>=1.9.1 in /nix/store/9kjhgqwv6pqalkcf2mg7y4x7b5r798yp-python3.7-cffi-1.13.2/lib/python3.7/site-packages (from ocrmypdf==9.0.3) (1.13.2)
  Requirement already satisfied: tqdm>=4 in /nix/store/c5gnlk3vv1dbpd65732fcsdizvx95kb5-python3.7-tqdm-4.36.1/lib/python3.7/site-packages (from ocrmypdf==9.0.3) (4.36.1)
  ERROR: Could not find a version that satisfies the requirement pdfminer.six==20181108 (from ocrmypdf==9.0.3) (from versions: none)
  ERROR: No matching distribution found for pdfminer.six==20181108 (from ocrmypdf==9.0.3)
```
