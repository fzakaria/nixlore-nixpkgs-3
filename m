From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] mesos: Add package
Date: Tue, 15 Jul 2014 21:29:42 +0000
Message-ID: <3266.c49095460@nixpkgs.nixlore.dev>
In-Reply-To: <3266@nixpkgs.nixlore.dev>
References: <3266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3266#issuecomment-49095460
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a whole bunch of work, I believe this is just about ready.

Checklist:
- [x] I can launch a mesos master and slave, and view the web ui
- [x] Python lib is installed and working properly
- [x] Python programs are wrapped properly (for `$PYTHONPATH`) and working
- [x] `setupHook` exports `$MESOS_NATIVE_JAVA_LIBRARY` and `$MESOS_NATIVE_LIBRARY`
- [x] Build-time maven dependencies are fetched deterministically
- [x] JARs are installed correctly
- [x] Relative paths in shell invocations (e.g. `tar`, `unzip`, `scp`) are properly replaced with full paths
- [ ] I still need to test launching a frameworks and tasks
