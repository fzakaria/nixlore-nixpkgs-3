From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python packages updates
Date: Sun, 24 Sep 2017 20:31:08 +0000
Message-ID: <29741.c331738186@nixpkgs.nixlore.dev>
In-Reply-To: <29741@nixpkgs.nixlore.dev>
References: <29741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29741#issuecomment-331738186
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've stopped using fetchpatch because of hash issues. What is actually the correct way to determine a hash for fetchpatch?

I don't think there's a way except to try running it with some incorrect hash.  (Not nice, yes.)  Dynamically generated patches like from github or cgit used to change in insignificant parts over time, and the normalization in `fetchpatch` helped that (that's why it was created).
