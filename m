From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahoviewer: init at 1.4.6
Date: Sun, 06 Mar 2016 12:42:22 +0000
Message-ID: <13667.c192884367@nixpkgs.nixlore.dev>
In-Reply-To: <13667@nixpkgs.nixlore.dev>
References: <13667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13667#issuecomment-192884367
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See my patch -- `gst-plugins-*` have setup hooks that populate `GST_PLUGIN_SYSTEM_PATH_1_0` at the build time, so if you set this variable in the wrapper like this:

```
  postInstall = ''
    wrapProgram $out/bin/ahoviewer \
      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
  '';
```

it should work.
