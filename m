From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update JDK 9 and Eclipse to GTK 3
Date: Thu, 29 Mar 2018 02:28:00 +0000
Message-ID: <36703.c377100327@nixpkgs.nixlore.dev>
In-Reply-To: <36703@nixpkgs.nixlore.dev>
References: <36703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36703#issuecomment-377100327
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually @NeQuissimus beat me to it by about 12 hours, you should thank him instead.  :)

(What we came up with was basically identical, #37870 was all that differed.  I stupidly didn't fetch before i started working on it ...)

Unless something has changed since I opened this PR, 9 is unused in nixpkgs, so dropping it should be trivial ...

... *except* that you need it to bootstrap building 10.  :)  (I tried bootstrapping with 8, but 10 refuses to build with a non-modular bootstrap JDK.)  So, ideas on how to solve that are welcome.  I'd rather not use the approach of out-of-tree bootstrap JDKs like was done for earlier versions if it can be helped ... but, maybe that's just academic since there's always gonna be _some_ out-of-tree bootstrapper at the root ... ?
