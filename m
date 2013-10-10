From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Re-implement python-wrapper with buildEnv.
Date: Thu, 10 Oct 2013 10:12:49 +0000
Message-ID: <834.c26042101@nixpkgs.nixlore.dev>
In-Reply-To: <834@nixpkgs.nixlore.dev>
References: <834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/834#issuecomment-26042101
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The setting 

```
extraCmds = ''
  export PYTHONHOME=${pythonPlone}
'';
```

looks odd to me. Python-wrapper sets the $PYTHONHOME variable, so every package that uses the correct python interpreter should have it automaticallly. If there are packages that the python-wrapper cannot find, then they should probably be added to the wrapper's `extraLibs` argument. Am I missing something?
