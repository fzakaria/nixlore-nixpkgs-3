From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spyder exec python processes which don't inherit the python path
Date: Mon, 11 Nov 2019 22:25:57 +0000
Message-ID: <70986.c552645145@nixpkgs.nixlore.dev>
In-Reply-To: <70986@nixpkgs.nixlore.dev>
References: <70986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70986#issuecomment-552645145
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. The other issue would then be, what is a user suppose to do if the modules they need for their python code aren't included by spyder.?

For example, say I was writing some code that uses NLTK (native language toolkit). I put the following into the editor
```
from nltk.tokenize import word_tokenize
 
print(word_tokenize("All work and no play makes jack dull boy. All work and no play makes jack a dull boy."))
```
and press the run button. The console says
```
runfile('/home/tyson/untitled0.py', wdir='/home/tyson')
Traceback (most recent call last):

...

  File "/home/tyson/untitled0.py", line 1, in <module>
    from nltk.tokenize import word_tokenize

ModuleNotFoundError: No module named 'nltk
```
