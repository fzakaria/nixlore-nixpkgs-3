From: "jefdaj" <jefdaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] r-modules: update CRAN, add Bioconductor data packages
Date: Wed, 13 Apr 2016 15:20:40 +0000
Message-ID: <14144.c209506502@nixpkgs.nixlore.dev>
In-Reply-To: <14144@nixpkgs.nixlore.dev>
References: <14144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14144#issuecomment-209506502
X-GitHub-Login: jefdaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To tell the truth I haven't ever looked that deeply into Hydra before. My only contact with it has been merging PRs, and sometimes the automated build will fail even if it's fine. So I assumed some fraction of package builds randomly fail too. Probably shouldn't assume things though!

If there aren't random failures, I suppose there must be some implicit dependency that my machine happens to satisfy, but Hydra doesn't?

Skimming the log files, there are two types of errors. One mentions `bioconductor.org`:

```
** preparing package for lazy loading
Warning in file(filename, "r", encoding = encoding) :
  unable to resolve 'bioconductor.org'
Error in file(filename, "r", encoding = encoding) : 
  cannot open the connection
Error : unable to load R code in package 'packageName'
```

And the other a `system()` call from inside R:

```
** preparing package for lazy loading
** help
*** installing help indices
** building package indices
** testing if installed package can be loaded
Error : .onLoad failed in loadNamespace() for 'packageName', details:
  call: system(paste(which, shQuote(names[i])), intern = TRUE, ignore.stderr = TRUE)
  error: error in running command
```

Network access isn't allowed during local or hydra builds, right? So the package shouldn't actually depend on contacting `bioconductor.org`. Some ideas:
- Maybe this is what it looks like when a package requires X to run during the install?
- Missing native dependency for reading a certain type of compiled code?
- Permissions issue? Seems unlikely

I'll try to figure it out in more detail sometime in the next couple days.
