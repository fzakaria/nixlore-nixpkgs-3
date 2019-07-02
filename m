From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue when writing a test
Date: Tue, 02 Jul 2019 20:24:03 +0000
Message-ID: <64142.c507830861@nixpkgs.nixlore.dev>
In-Reply-To: <64142@nixpkgs.nixlore.dev>
References: <64142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64142#issuecomment-507830861
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Line 13 in your test causes the the memory problem: `virtualisation.memorySize = 128;` 128 MB is a bit tight. I could launch the tests with 512.
