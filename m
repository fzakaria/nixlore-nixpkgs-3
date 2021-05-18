From: "peteut" <peteut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: selenium server cant start crome using its driver
Date: Tue, 18 May 2021 13:20:58 +0000
Message-ID: <15316.c843166446@nixpkgs.nixlore.dev>
In-Reply-To: <15316@nixpkgs.nixlore.dev>
References: <15316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15316#issuecomment-843166446
X-GitHub-Login: peteut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe related: `selenium` is not looking for `google-chrome-stable`, ie. `binary_location` must be provided. 
Here is an example:

```python
import shutil
import typing
from contextlib import closing
from selenium import webdriver
from selenium.webdriver import ChromeOptions


def chrome(browser_name: str ="google-chrome-stable") -> typing.ContextManager[webdriver.Chrome]:
    opts = ChromeOptions()
    opts.binary_location = shutil.which(browser_name)
    opts.add_argument("--headless")
    return closing(webdriver.Chrome(options=opts))


def save(*args, **kwargs):
    with chrome() as driver:
        return altair_saver.save(
            *args, 
            method="selenium",
            webdriver=driver,
            **kwargs,
        )
```
