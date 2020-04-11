From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quvi doesn't work
Date: Sat, 11 Apr 2020 10:16:38 +0000
Message-ID: <15554.c612385739@nixpkgs.nixlore.dev>
In-Reply-To: <15554@nixpkgs.nixlore.dev>
References: <15554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15554#issuecomment-612385739
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I'm not sure whether this solves this issue in its entirety, two things brought me a bit closer fixing it:

- Adding `"${lua5_sockets}/lib/lua/${lua5.luaversion}/?.so"` to the `LUA_CPATH`: 
  ```
  wrapProgram $out/bin/quvi --set LUA_CPATH "${lua5_sockets}/lib/lua/${lua5.luaversion}/?.so"
  ```
- Using `lua52` instead of `lua51`. In `all-packages.nix`:
  ```
  quvi = callPackage ../applications/video/quvi/tool.nix {
    lua5_sockets = lua52Packages.luasocket;
    lua5 = lua5_2;
  };
  ```

I don't have any experience with Lua, though, so there might be a better solution.

After doing this, I get a very different error which I had not yet the time to investigate (and which is why I didn't open a PR yet):

```
quvi get "https://www.youtube.com/watch?v=guMLPr6eBLo"
error: libquvi: while parsing media properties: ...0.9.20131130/share/libquvi-scripts/0.9/media/youtube.lua:121: no match: url_encoded_fmt_stream_map
```
