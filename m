From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-12_x: 12.5.0 -> 12.6.0
Date: Thu, 04 Jul 2019 08:29:09 +0000
Message-ID: <64253.c508391888@nixpkgs.nixlore.dev>
In-Reply-To: <64253@nixpkgs.nixlore.dev>
References: <64253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64253#issuecomment-508391888
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that, I'm reverting it in https://github.com/NixOS/nixpkgs/pull/64287
node seems to add "-latomic" https://github.com/nodejs/node/pull/28232, which is is a gcc library. I'm not sure why it checks the condition `llvm_version!=0`
