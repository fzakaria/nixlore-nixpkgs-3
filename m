From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: init at v10.0.0
Date: Fri, 27 Apr 2018 14:44:13 +0000
Message-ID: <39564.c384991843@nixpkgs.nixlore.dev>
In-Reply-To: <39564@nixpkgs.nixlore.dev>
References: <39564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39564#issuecomment-384991843
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work! I was just packaging it myself, before I realized that someone else had done it.

I just made a small modification to also apply the no-xcodebuild patch. Without it, modules with native dependencies (such as hiredis) will not build properly on macOS: https://github.com/NixOS/nixpkgs/commit/abbf9656830f7f77210770a86b6044be4abb89e8
