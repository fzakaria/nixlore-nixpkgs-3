From: "janat08" <janat08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs missing icu- internalization
Date: Sat, 01 Jun 2019 08:00:34 +0000
Message-ID: <62365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62365
X-GitHub-Login: janat08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://nodejs.org/docs/latest-v11.x/api/intl.html#intl_internationalization_support
Appears to compile with non-default no icu option even if the option doesn't appear to be passed in build.

### Steps to reproduce

```js
const january = new Date(9e8);
const english = new Intl.DateTimeFormat('en', { month: 'long' });
const spanish = new Intl.DateTimeFormat('es', { month: 'long' });

console.log(english.format(january));
// Prints "January"
console.log(spanish.format(january));
// Prints "M01" on small-icu
// Should print "enero"
```
prints January for spanish

## Technical details
tested with 11, already uninstalled. system/OS has icu installed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62365
