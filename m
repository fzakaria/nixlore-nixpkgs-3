From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nbstripout: init at 0.3.0
Date: Mon, 08 May 2017 07:37:05 +0000
Message-ID: <25609.c299794870@nixpkgs.nixlore.dev>
In-Reply-To: <25609@nixpkgs.nixlore.dev>
References: <25609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25609#issuecomment-299794870
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This pull request also contains the required dependencies as separate commits. Is that ok, or should I open separate pull requests for each commit?

Nope, this is typically the preferred way!

> Why is it trying to download pytest-runner with easy_install as the package is already defined in buildInputs? I looked at other packages that use pytestrunner as a build input and they don't seem to do anything special, just add pytestrunner as a build input.

This is indeed odd. So, I see that in the `setup.py` they even add it as `setup_requires`, that's extreme! After a quick look at the code I also don't see why its needed there. In any case, this doesn't explain why it can't find `pytest-runner`.

I suggest you wipe [this line](https://github.com/kynan/nbstripout/blob/0.2.9/setup.py#L7), e.g. with `substituteInplace` or `sed`.
