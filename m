From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] targetcli: 2.1.fb49 -> 2.1.51
Date: Fri, 15 Nov 2019 13:41:18 +0000
Message-ID: <67749.c554362483@nixpkgs.nixlore.dev>
In-Reply-To: <67749@nixpkgs.nixlore.dev>
References: <67749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67749#issuecomment-554362483
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg I am almost about to give up on the test. It seems to be reliably unreliable. My guess is that `iscsistart` does not like it when there are more than two network interfaces available (there are some mentions on google). I can't see  a way to eliminate the problem.
Using `iscsistart` to test the functionality seems just not to be the right approach. Maybe the best way is to implement some basic NixOS modules for targetcli/iscsid first and and then base the test on iscsid/iscsiadm.
