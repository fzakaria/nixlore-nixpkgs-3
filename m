From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkl: init at 2019.0.117
Date: Thu, 04 Oct 2018 02:28:43 +0000
Message-ID: <47182.c426864923@nixpkgs.nixlore.dev>
In-Reply-To: <47182@nixpkgs.nixlore.dev>
References: <47182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47182#issuecomment-426864923
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was easy!  Since the majority of `mkl` doesn't actually need `libomp` and applications that use those portions of `mkl` are already expected to manipulate LD_LIBRARY_PATH [1], I think we can just make this entire thing a fixed-output derivation and save a ton of build time + space.  This seems a lot cleaner to me; let me know what you guys think.

[1] For example, see: https://github.com/oxfordcontrol/osqp/blob/master/docs/get_started/linear_system_solvers.rst#install-with-anaconda
