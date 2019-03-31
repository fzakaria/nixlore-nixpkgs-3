From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv does not match bundler gem to ruby version
Date: Sun, 31 Mar 2019 22:48:51 +0000
Message-ID: <54303.c478392848@nixpkgs.nixlore.dev>
In-Reply-To: <54303@nixpkgs.nixlore.dev>
References: <54303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54303#issuecomment-478392848
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had an issue with identical symptoms, however your solution didn’t work for me (I don’t exclude a misuse of bundlerEnv in my case though). After investigation, my issue is related to the change in https://github.com/NixOS/nixpkgs/pull/51842#issuecomment-478392799 (follow the link for details), which comes later than your current version, and that I solved with a "simple"
```
bundlerEnv {
  (...)
  ruby = ruby_2_4.overrideAttrs(old: {
    postInstall = builtins.replaceStrings [" --destdir $GEM_HOME"] [""] old.postInstall;
  })
}
```

If I’m right, this will be an issue in the same situation as you, that is whenever the ruby version is not the latest one.

I post it there so that people with similar issue can try both solutions.
