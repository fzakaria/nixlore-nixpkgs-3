From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkl: incorrect install_name on Darwin
Date: Tue, 19 Mar 2019 22:35:43 +0000
Message-ID: <57697.c474611233@nixpkgs.nixlore.dev>
In-Reply-To: <57697@nixpkgs.nixlore.dev>
References: <57697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57697#issuecomment-474611233
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps libmkl_intel_thread.dylib isn't located in $out/lib and not patched because of that? Using `buildInputs = [ fixDarwinDylibNames ];` will do about the same thing as your snipped, but also just looks at `/lib` and might not be usable if that's the issue. Incorrect install_names are often a problem, I described it briefly here https://nixos.org/nixpkgs/manual/#sec-darwin.
