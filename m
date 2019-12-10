From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapGAppsHook without GST (or GRL): makeWrapper doesn't understand the arg GI_TYPELIB_PATH
Date: Tue, 10 Dec 2019 18:27:20 +0000
Message-ID: <75443.c564168174@nixpkgs.nixlore.dev>
In-Reply-To: <75443@nixpkgs.nixlore.dev>
References: <75443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75443#issuecomment-564168174
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`makeWrapperArgs = [ "\"\${gappsWrapperArgs[@]}\"" ];` should work, through passing bash snippets through args/flags is not something I can recommend. It will probably break with https://github.com/NixOS/nixpkgs/pull/72074.

I suggest using

```
preFixup = ''
  makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
'';
```

cc @worldofpeace
