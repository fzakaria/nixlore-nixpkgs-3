From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBIx::Class test failure
Date: Tue, 14 Apr 2015 16:40:48 +0000
Message-ID: <6837.c92968288@nixpkgs.nixlore.dev>
In-Reply-To: <6837@nixpkgs.nixlore.dev>
References: <6837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6837#issuecomment-92968288
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I think it should be fine to disable the check phase if you're using the same DBIxClass version that is currently committed to nixpkgs (not the updated version).

As far as I can remember, the `t/100populate.t` test only fails because today's date is >= March 2015.
If I understood the issue correctly, they wanted to disable some warnings after this date, so they made a test that fails loudly if they hadn't disabled those warnings by this date. Or something similar, I'm not sure to be honest.

Basically, the fix was to remove the warning and the test. Since this was the only failure in the test suite, it should be harmless.
