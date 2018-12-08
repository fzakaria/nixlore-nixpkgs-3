From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: 1.11.0 -> 1.12.0
Date: Sat, 08 Dec 2018 11:41:27 +0000
Message-ID: <51720.c445452999@nixpkgs.nixlore.dev>
In-Reply-To: <51720@nixpkgs.nixlore.dev>
References: <51720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51720#issuecomment-445452999
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that the testing/check phase is disabled for the bootstrap version at the moment.
I introduced it with https://github.com/NixOS/nixpkgs/commit/f4f488de21c971c1280fff11b8fe217fa8ad015e#diff-a9931c506e99f6acd6420fb8c119b55cR161
I did it because I figured that checking the bootstrapping version has not much of a value and is just prolonging the build time. It should be enough of a test If it builds ldc correctly and all tests are successful there.
I should have removed the code for it with that commit.

In that case you can just leave your patch as is or make the changes, I leave it up to you. If you don't want to make the cleanup I will do it afterwards.
Let me know when you are ready for merging, I will trigger a GrahamcOfBorg build for testing.
