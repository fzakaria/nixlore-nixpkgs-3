From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sup: update to latest version
Date: Sun, 27 Oct 2013 20:55:42 +0000
Message-ID: <1071.c27178982@nixpkgs.nixlore.dev>
In-Reply-To: <1071@nixpkgs.nixlore.dev>
References: <1071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1071#issuecomment-27178982
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovek323: Thanks. It builds and runs now.

For reference, this is what happens if you run sup _without_ configuring sources. Not very friendly, but it just means that sources aren't set up (AFAICS). Touching ~/.sup/sync-back-ok was a quick way to get past this and test that it ran.
```
$ ./result/bin/sup
/nix/store/q82vap3l2qq20zfifw50p5ycwcy7s5yh-sup-f27661b1656ae1f0d28fd89595b5a16f268d8d3d/lib/ruby/gems/1.9/gems/sup-999/lib/sup/util.rb:123: warning: already initialized constant EXTRACT_FIELD_NAME_RE
[2013-10-27 21:43:15 +0100] ERROR: oh crap, an exception
----------------------------------------------------------------
We are very sorry. It seems that an error occurred in Sup. Please
accept our sincere apologies. Please submit the contents of
/home/bfo/.sup/exception-log.txt and a brief report of the
circumstances to https://github.com/sup-heliotrope/sup/issues so that
we might address this problem. Thank you!

Sincerely,
The Sup Developers
----------------------------------------------------------------
--- Errno::ENOENT from thread: main
No such file or directory - /home/bfo/.sup/sync-back-ok
/nix/store/q82vap3l2qq20zfifw50p5ycwcy7s5yh-sup-f27661b1656ae1f0d28fd89595b5a16f268d8d3d/lib/ruby/gems/1.9/gems/sup-999/lib/sup.rb:199:in `readlines'
/nix/store/q82vap3l2qq20zfifw50p5ycwcy7s5yh-sup-f27661b1656ae1f0d28fd89595b5a16f268d8d3d/lib/ruby/gems/1.9/gems/sup-999/lib/sup.rb:199:in `check_syncback_settings'
/nix/store/q82vap3l2qq20zfifw50p5ycwcy7s5yh-sup-f27661b1656ae1f0d28fd89595b5a16f268d8d3d/lib/ruby/gems/1.9/gems/sup-999/bin/sup:156:in `<module:Redwood>'
/nix/store/q82vap3l2qq20zfifw50p5ycwcy7s5yh-sup-f27661b1656ae1f0d28fd89595b5a16f268d8d3d/lib/ruby/gems/1.9/gems/sup-999/bin/sup:73:in `<top (required)>'
/nix/store/q82vap3l2qq20zfifw50p5ycwcy7s5yh-sup-f27661b1656ae1f0d28fd89595b5a16f268d8d3d/bin/.sup-wrapped:19:in `load'
/nix/store/q82vap3l2qq20zfifw50p5ycwcy7s5yh-sup-f27661b1656ae1f0d28fd89595b5a16f268d8d3d/bin/.sup-wrapped:19:in `<main>'
```
