From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add mathematica version 9.0.0
Date: Sun, 15 Sep 2013 15:21:02 +0000
Message-ID: <968.c24473348@nixpkgs.nixlore.dev>
In-Reply-To: <968@nixpkgs.nixlore.dev>
References: <968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/968#issuecomment-24473348
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The shell change was because it was to be used at _run time_; grep and others are available at _build time_ but not necessarily at _run time_. So here it's fine w.r.t grep usage.
- Don't set platforms, currently it's just an instruction for Hydra to build the package on the platforms (it will just complain that it shan't build unfree packages).
