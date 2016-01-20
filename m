From: "meteficha" <meteficha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromedriver can't find Chromium
Date: Wed, 20 Jan 2016 18:49:42 +0000
Message-ID: <12505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12505
X-GitHub-Login: meteficha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using NixOS 15.09.911.53286a8.  

If you just install chromium and chromedriver, you'll get this:

```
On terminal A:
$ chromedriver --verbose
Starting ChromeDriver 2.14.313457 (3d645c400edf2e2c500566c9aa096063e707c9cf) on port 9515
Only local connections are allowed.

On terminal B:
$ curl -XPOST 'http://localhost:9515/session' --data '{"desiredCapabilities":{"browserName":"chrome"}}'
{"sessionId":"cc018e4c7202ae2368e706684fca1c4a","status":13,"value":{"message":"unknown error: cannot find Chrome binary\n  (Driver info: chromedriver=2.14.313457 (3d645c400edf2e2c500566c9aa096063e707c9cf),platform=Linux 4.3.0 x86_64)"}}

On terminal A:
[1,263][INFO]: COMMAND InitSession {
   "desiredCapabilities": {
      "browserName": "chrome"
   }
}
[1,263][INFO]: RESPONSE InitSession unknown error: cannot find Chrome binary
[1,263][DEBUG]: Log type 'driver' lost 0 entries on destruction
[1,263][DEBUG]: Log type 'browser' lost 0 entries on destruction
```

However, there's a way of making it work:

```
On terminal A:
$ sudo ln -s `which chromium-browser` /bin/chromium-browser
$ chromedriver  --verbose
Starting ChromeDriver 2.14.313457 (3d645c400edf2e2c500566c9aa096063e707c9cf) on port 9515
Only local connections are allowed.

On terminal B:
$ curl -XPOST 'http://localhost:9515/session' --data '{"desiredCapabilities":{"browserName":"chrome"}}'
{"sessionId":"14cdd10a5aa9ecfcb0122fee3420d235","status":0,"value":{"acceptSslCerts":true,"applicationCacheEnabled":false,"browserConnectionEnabled":false,"browserName":"chrome","chrome":{"userDataDir":"/tmp/.com.google.Chrome.t6towJ"},"cssSelectorsEnabled":true,"databaseEnabled":false,"handlesAlerts":true,"javascriptEnabled":true,"locationContextEnabled":true,"mobileEmulationEnabled":false,"nativeEvents":true,"platform":"Linux","rotatable":false,"takesHeapSnapshot":true,"takesScreenshot":true,"version":"45.0.2454.93","webStorageEnabled":true}}

On terminal A:
[3,384][INFO]: COMMAND InitSession {
   "desiredCapabilities": {
      "browserName": "chrome"
   }
}
[3,384][INFO]: Populating Preferences file: {
   "alternate_error_pages": {
      "enabled": false
   },
   "autofill": {
      "enabled": false
...
```

It seems that chromedriver [only ever tries to find chromium on certain predefined paths](https://code.google.com/p/chromium/codesearch#chromium/src/chrome/test/chromedriver/chrome/chrome_finder.cc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12505
