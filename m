From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost headers: not recognized as "system"
Date: Mon, 17 Oct 2016 14:39:33 +0000
Message-ID: <15931.c254226695@nixpkgs.nixlore.dev>
In-Reply-To: <15931@nixpkgs.nixlore.dev>
References: <15931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15931#issuecomment-254226695
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same issue with GCC. When using boost and `-Werror`, I get errors like this one:

```
include/boost/date_time/gregorian/conversion.hpp:31:16: error: enumeration value ‘min_date_time’ not handled in switch [-Werror=switch-enum]
```

My IDE also gets confused by the non-existing `include/boost`. It would be nicer to have full paths to the boost headers in the error message.

@wkennington why were the `#line` directives added?
