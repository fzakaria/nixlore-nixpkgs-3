From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document design behind `/run/opengl-driver`
Date: Sat, 03 Sep 2016 11:43:12 +0000
Message-ID: <6802.c244541871@nixpkgs.nixlore.dev>
In-Reply-To: <6802@nixpkgs.nixlore.dev>
References: <6802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6802#issuecomment-244541871
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could hard-code the driver used during build-time, via a wrapper to the executables that sets `$LD_LIBRARY_PATH`. Then it would be "pure", i.e. always using the same libGL regardless of the system it's run on. If that system happened to be using a different type of in-kernel driver, such pure approach would cause problems, _I think_.
