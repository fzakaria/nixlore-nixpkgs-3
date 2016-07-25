From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Manual page validation & generation is getting too slow
Date: Mon, 25 Jul 2016 22:07:32 +0000
Message-ID: <17261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17261
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current amount of configuration options the system rebuild process is approaching unbearably long times (10+s on my CPU from 2007).
With the amount of options growing exponentially this is going to be a serious problem quite soon.

I noticed `xsltproc` only uses one core for validation, so a big speedup is trivialy achievable. Sadly, `xsltproc`  doesn’t support multithreading, but the manual generation should be easily paralellizable, by splitting the manual sections up in single derivations.
Maybe even one for each nix module file, that would also lead to the manual not completely rebuilding on every change to an option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17261
