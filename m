From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedometer: init at 2.8
Date: Mon, 08 Jan 2018 20:30:24 +0000
Message-ID: <33627.c356086688@nixpkgs.nixlore.dev>
In-Reply-To: <33627@nixpkgs.nixlore.dev>
References: <33627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33627#issuecomment-356086688
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay! I think I've figured it out. In short...

Speedometer, upstream, ships with only one meaningful file: speedometer.py, which is what should be packaged as an application. The application is named speedometer. So far, so good, but buildPythonApplication creates two additional files: .speedometer-wrapped and speedometer. The former is a python script wrapping speedometer.py, the latter is a bash script wrapping .speedometer-wrapped.

(At least, I'm assuming that's what does it. Something seems to have parsed speedometer.py in a complex way in order to create it, which is worrying.)

.speedometer-wrapped runs `from speedometer import console`, and that's where it all goes pear-shaped. Python imports prefer files without extension to .py files, so it attempts to import the *bash script*, but it prefers .pyc files to everything else -- which is why this worked prior to commit d945b3e.

I don't think name clashes of this sort are uncommon, so probably that commit should be reverted until the bug is fixed. @FRidh, thoughts?
