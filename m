From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to customize modules available to ipython?
Date: Sun, 28 Jul 2013 13:59:18 +0000
Message-ID: <64.c21683916@nixpkgs.nixlore.dev>
In-Reply-To: <64@nixpkgs.nixlore.dev>
References: <64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64#issuecomment-21683916
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric: What kind of config option did you have in mind? enablePollution = true? Or something more advanced?

I guess we could implement our own PYTHON3PATH handling, like suggested in the 2nd post at http://bugs.python.org/issue2375:

Add to site.py:
sys.path[1:1] = os.getenv("PYTHON3PATH", "").split(os.pathsep)

We could even extend this to include major.minor version numbers.

Also, I'd like to point out that installing a python module in your profile probably means that you also want it "activated". Modules don't end up in the profile by accident :-) That's why I'd like python modules in .nix-profile/ to work out of the box.
