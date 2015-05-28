From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Proposal: Set HOME enviroment variable to current build directory in build phases
Date: Thu, 28 May 2015 12:17:20 +0000
Message-ID: <8037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8037
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find myself packaging a few Java and Python programs these days. Most of these programs utilise build tools like `ant`, `gradle`, `maven`, `pip`, `pants` etc. Most of these tools try to create files in the current user's home directory at one point, e.g. to generate caches. Of course this breaks the build as they won't have write access to `/homeless-shelter`.

At first, once the build broke due to these permission issues, I would then go to the build tool's website to look for environment variables, command-line options etc to override the directory that it's trying to write to. You can easily waste a lot of time trying to track these. Some packages use a number of these build tools (for different languages). It then occurred to me that I could just set `HOME` to the current working directory before trying to build. As you can imagine, this made my life so much easier.

Sometimes, I have to override the build phase just to set this variable. I think setting HOME to default to current working directory in all build phases will make our lives easier as well as make Travis happier. I have seen quite a few packages fail Travis tests (eg Mesos) because of the said permission issues, yet the same packages build fine outside Travis. The reason being that these packages override the said variables in say the `preBuild` hook. I think Travis forks these as separate processes.

What do you guys think. Would this be a good idea?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8037
