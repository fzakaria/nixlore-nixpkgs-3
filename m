From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add virtualenvwrapper and its dependencies
Date: Fri, 18 Jul 2014 13:52:55 +0000
Message-ID: <3314.c49432780@nixpkgs.nixlore.dev>
In-Reply-To: <3314@nixpkgs.nixlore.dev>
References: <3314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3314#issuecomment-49432780
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- A virtualenvwrapper script (called virtualenvwrapper.sh) tries to use the programm "which", which isn't available. Should I patch the shell script or add a runtime dependency on "which" ?

The best is to patch the script by substituting `which` with `${which}/bin/which`. Use `substituteInPlace` for this job.
- Python could not import the module virtualenvwrapper.hook_loader (this is the error message when using virtualenvwrapper scripts). I think this is the desired behavior, right? NixOS's python knows nothing about virtualenvwrapper. Is there a simple workaround? Sure, we can use python27Full with virtualenv\* in extraLibs but this is a bit complicated. If a user installs virtualenvwrapper it should work out of the box.

Doesn't `nix-shell -p pythonPackages.python -p pythonPackages.virtualenvwrapper` let you import virtualenvwrapper in the python shell?
