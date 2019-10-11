From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox, firefox-bin: 69.0.2 -> 69.0.3
Date: Fri, 11 Oct 2019 15:38:37 +0000
Message-ID: <70976.c541115169@nixpkgs.nixlore.dev>
In-Reply-To: <70976@nixpkgs.nixlore.dev>
References: <70976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70976#issuecomment-541115169
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot compile `firefox` with the following error.
```
error[E0506]: cannot assign to `self.input.cached_token` because it is borrowed
   --> /build/firefox-68.1.0/third_party/rust/cssparser/src/parser.rs:584:17
    |
559 |     pub fn next_including_whitespace_and_comments(&mut self) -> Result<&Token<'i>, BasicParseError<'i>> {
    |                                                   - let's call the lifetime of this reference `'1`
...
572 |             Some(ref cached_token)
    |                  ---------------- borrow of `self.input.cached_token` occurs here
...
584 |                 self.input.cached_token = Some(CachedToken {
    |                 ^^^^^^^^^^^^^^^^^^^^^^^ assignment to borrowed `self.input.cached_token` occurs here
...
596 |         Ok(token)
    |         --------- returning this value requires that `self.input.cached_token.0` is borrowed for `'1`
```
Maybe related:

https://users.rust-lang.org/t/not-building-thunderbird-68-1-1-with-rust-1-38-0/33123
https://github.com/servo/rust-cssparser/pull/245
https://github.com/NixOS/nixpkgs/pull/70735#issuecomment-540850118
