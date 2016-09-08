From: "ayyess" <ayyess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Money-Manager-Ex: 0.9.5.1 -> 1.2.7
Date: Thu, 08 Sep 2016 09:08:30 +0000
Message-ID: <18402.c245538640@nixpkgs.nixlore.dev>
In-Reply-To: <18402@nixpkgs.nixlore.dev>
References: <18402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18402#issuecomment-245538640
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failed with

```
In file included from ./src/general_report_manager.cpp:20:0:

./src/general_report_manager.h:102:5: error: 'wxWebView' does not name a type

     wxWebView* m_outputHTML;
```

This error occurs when wxWidgets is compiled without `--enable-webview --enable-webview-webkit` or `webkitgtk` is not installed.
How can it be ensured that `withWebKit = true`?
