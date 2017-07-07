From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nonexistent directories in PATH
Date: Fri, 07 Jul 2017 17:18:21 +0000
Message-ID: <27195.c313741832@nixpkgs.nixlore.dev>
In-Reply-To: <27195@nixpkgs.nixlore.dev>
References: <27195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27195#issuecomment-313741832
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to our use of the foreign-env plugin for Fish initialization on NixOS. NixOS generates POSIX shell scripts for setting up the environment, and the fish foreign environment plugin simply runs those scripts, monitors the environment changes, and then reproduces them in fish. It doesn't suppress error messages, and it does not check to see whether files exist in the PATH variable and similar, so effectively neither do we.

We used to suppress all messages during the NixOS portion of fish initialization (an oversight) and so all this was invisible for a time.
