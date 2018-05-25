From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: speechSynthesis does not work
Date: Fri, 25 May 2018 09:23:53 +0000
Message-ID: <41074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41074
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce:
```
nix-env -i speech-dispatcher espeak chromium 
chromium --enable-speech-dispatcher
```
```js
var msg = new SpeechSynthesisUtterance();
msg.text = "Hello, World!";
msg.lang = "en";
speechSynthesis.speak(msg);
```
expected: should say hello world
obtained: silence
```html
<a href="#" onclick="test()">Test</a>
```
```js
window.test = function(){
  window.speechSynthesis.onvoiceschanged = function() {
    console.log(window.speechSynthesis.getVoices())
  };
}
```
expected: should return an non-empty array of `SpeechSynthesisVoice`
obtained: empty array

see: https://jsfiddle.net/wdhLd55r/2/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41074
