From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slack: dark-mode introduces XSS vulnerability
Date: Wed, 08 May 2019 17:56:51 +0000
Message-ID: <61155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61155
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `slack` package includes the following Javascript snippet when `darkMode` is enabled:
```js
    document.addEventListener('DOMContentLoaded', function() {
    let tt__customCss = ".menu ul li a:not(.inline_menu_link) {color: #fff !important;}"
    $.ajax({
        url: 'https://cdn.rawgit.com/laCour/slack-night-mode/master/css/raw/black.css',
        success: function(css) {
            \$("<style></style>").appendTo('head').html(css + tt__customCss);
            \$("<style></style>").appendTo('head').html('#reply_container.upload_in_threads .inline_message_input_container {background: padding-box #545454}');
            \$("<style></style>").appendTo('head').html('.p-channel_sidebar {background: #363636 !important}');
            \$("<style></style>").appendTo('head').html('#client_body:not(.onboarding):not(.feature_global_nav_layout):before {background: inherit;}');
        }
      });
    });

```
As this is executed in the context of an Electron app, a malicious script would at the minimum have full access to Slack data, and at worst have remote execution ability using Electron/Node.js APIs.

Recommendation: Fetch the source for `black.css` using `fetchurl` or similar, and include in the package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61155
