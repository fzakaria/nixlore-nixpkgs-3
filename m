From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 200 nixos-containers
Date: Tue, 12 Nov 2019 18:14:42 +0000
Message-ID: <67970.c553023821@nixpkgs.nixlore.dev>
In-Reply-To: <67970@nixpkgs.nixlore.dev>
References: <67970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67970#issuecomment-553023821
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took @arianvp's information and created 1) a small program `print-file-limits` that prints `RLIMITS_NOFILE`, and 2) a VM to test `print-file-limits` as a process and service for comparison.  

I documented the test in a gist \[[1](https://gist.github.com/boxofrox/eeb9cba5b25d4caad7b47a26039b1b61)\] in case @davidak wants to review the numbers on his environment.  I didn't find a way in my tests to affect the `RLIMIT_NOFILE` value in a systemd service despite setting `systemd.extraConfig = "DefaultLimitNOFILE=128K:512K"`.

I don't find many opportunities to tinker with NixOS, but this little program and test VM was surprisingly easy to set up :smiley:.

\[1\]: https://gist.github.com/boxofrox/eeb9cba5b25d4caad7b47a26039b1b61
