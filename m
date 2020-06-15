From: "tolbrino" <tolbrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR23: init at 23.0.2
Date: Mon, 15 Jun 2020 06:31:45 +0000
Message-ID: <87738.c643931475@nixpkgs.nixlore.dev>
In-Reply-To: <87738@nixpkgs.nixlore.dev>
References: <87738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87738#issuecomment-643931475
X-GitHub-Login: tolbrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this also build the new docs chunks to enable documentation support in the shell and elrang_ls?

Yes, works like a charm.

```
1> h(erlang, now, 0). 

  -spec now() -> Timestamp when Timestamp :: timestamp().

Deprecated:
  erlang:now/0 is deprecated; see the "Time and Time Correction in Erlang" chapter of the ERTS User's Guide for more information

  Types:
    -type timestamp() ::
          {MegaSecs :: non_neg_integer(),
           Secs :: non_neg_integer(),
           MicroSecs :: non_neg_integer()}.

  Warning:
    This function is deprecated. Do not use it.

    For more information, see section Time and Time Correction in the User's Guide. Specifically, section Dos and Dont's describes what to use instead of erlang:now/0.

  Returns the tuple {MegaSecs, Secs, MicroSecs}, which is the elapsed time since 00:00 GMT, January 1, 1970 (zero hour), if provided by the underlying OS. Otherwise some other point in time is chosen. It is also guaranteed that the following calls to this BIF return continuously increasing values. Hence, the return value from erlang:now/0 can be used to generate
  unique time stamps. If it is called in a tight loop on a fast machine, the time of the node can become skewed.

  Can only be used to check the local time of day if the time-zone information of the underlying OS is properly configured.
ok
```
