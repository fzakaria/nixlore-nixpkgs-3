From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'bower' utility is broken
Date: Wed, 07 Jan 2015 18:22:09 +0000
Message-ID: <5629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5629
X-GitHub-Login: bburdette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bower utility installs successfully, but doesn't run.  A sample session:

[bburdette@nixosthe1:~]$ nix-env -i bin-bower
installing ‘bin-bower-1.3.12’
building path(s) ‘/nix/store/f0r368pfxwdl00l5mqxwsxsmyjcyizxh-user-environment’
created 2527 symlinks in user environment

[bburdette@nixosthe1:~]$ bower

module.js:340
    throw err;
          ^
Error: Cannot find module 'es5-ext/object/assign'
    at Function.Module._resolveFilename (module.js:338:15)
    at Function.Module._load (module.js:280:25)
    at Module.require (module.js:364:17)
    at require (module.js:380:17)
    at Object.<anonymous> (/nix/store/39ig3zjd3q67q0m1xac396gdvhmhx5jr-node-d-0.1.1/lib/node_modules/d/index.js:3:21)
    at Module._compile (module.js:456:26)
    at Object.Module._extensions..js (module.js:474:10)
    at Module.load (module.js:356:32)
    at Function.Module._load (module.js:312:12)
    at Module.require (module.js:364:17)

[bburdette@nixosthe1:~]$

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5629
