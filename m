From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bundix does not work: "Could not find 'bundler'"
Date: Thu, 05 Sep 2019 04:33:05 +0000
Message-ID: <68089.c528192519@nixpkgs.nixlore.dev>
In-Reply-To: <68089@nixpkgs.nixlore.dev>
References: <68089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68089#issuecomment-528192519
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's because the Gemfile.lock was created with bundler2, which currently is not in nixpkgs.
Can you try the following?
```diff
diff --git i/Gemfile.lock w/Gemfile.lock
index 948509e..48c1902 100644
--- i/Gemfile.lock
+++ w/Gemfile.lock
@@ -280,4 +280,4 @@ DEPENDENCIES
   unicorn
 
 BUNDLED WITH
-   2.0.1
+   1.17.2
```
