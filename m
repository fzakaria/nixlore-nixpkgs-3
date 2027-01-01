From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussing the legality/viability of using the Wayback Machine to freeze proprietary download links
Date: Fri, 01 Jan 2027 10:19:46 +0000
Message-ID: <359366.c8278794157@nixpkgs.nixlore.dev>
In-Reply-To: <359366@nixpkgs.nixlore.dev>
References: <359366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359366#issuecomment-8278794157
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regardless of legality, I don't think this is a viable option. Their bot blocking is (accurately) identifying that Nix's `fetchzip` is not a human, and is blocking its requests:
```txt
trying https://web.archive.org/web/20190823153624/http://ephifonts.com/downloads/helvetica-neue-lt-std.zip
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 429
Warning: Problem : HTTP error. Retrying in 1 second. 3 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 429
Warning: Problem : HTTP error. Retrying in 2 seconds. 2 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 429
Warning: Problem : HTTP error. Retrying in 4 seconds. 1 retry left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 429
error: cannot download source from any mirror
```
When I use `nix-prefetch-url`, I get this response, confirming that the request is seen as bot activity.
```html
       <!doctype html>
       <html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
       <title>429 Too Many Requests</title></head>
       <body style="font-family: sans-serif; max-width: 40em; margin: 2em auto; padding: 0 1em; line-height: 1.5">
       <h1>Too many requests</h1>
       <p>Your request is being blocked because our system has flagged it as suspected abusive bot traffic that is degrading the performance of the Wayback Machine.</p>
       <p>We recognize this might be a false positive designation, that you might be a normal human and browser just trying to use our service. We apologize if that is the case.</p>
       <p>Please know we are actively working to provide better service to humans and block high-volume robotic traffic that is overloading our systems. We wish that was an easier task.</p>
       <p id="rl-email" data-why="N3">Please email info@archive.org with your OS/Browser and external IP address and the code N3 if you would like us to look into this further.</p>
       <div id="rl-ref" hidden>
       <p>If you would like us to look into this further, please email info@archive.org with your OS/Browser and this reference:</p>
       <p><code id="rl-ref-line" style="overflow-wrap: anywhere"></code></p>
       </div>

       <script>
       (function () {
         if (!window.fetch) return;
         fetch('/__wb/rl-ref', {credentials: 'same-origin', cache: 'no-store'}).then(function (r) {
           return r.ok ? r.text() : '';
         }).then(function (ref) {
           ref = ref.trim();
           if (!ref || ref.length > 300) return;
           var why = document.getElementById('rl-email').getAttribute('data-why') || '';
           if (/^[A-Z][0-9]{1,2}$/.test(why)) ref += ' \u00b7 ' + why;
           document.getElementById('rl-ref-line').textContent = ref;
           document.getElementById('rl-email').hidden = true;
           document.getElementById('rl-ref').hidden = false;
         }).catch(function () {});
       })();
       </script>
       </body></html>
```
