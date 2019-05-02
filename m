From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IOError: Cannot open resource "http://www.reportlab.com/rsrc/encryption.gif"
Date: Thu, 02 May 2019 18:58:20 +0000
Message-ID: <60791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60791
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to get latest git master and the error appears for ReportLab:

```
ERROR: test0 (test_platypus_images.PlatypusImagesTestCase)
Make a platypus document
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/reportlab-3.5.19/tests/test_platypus_images.py", line 81, in test0
    run()
  File "/build/reportlab-3.5.19/tests/test_platypus_images.py", line 76, in run
    doc.build(story)
  File "/nix/store/n8dqidvwcpmjp64a4g59vfivydyx2674-python2.7-reportlab-3.5.19/lib/python2.7/site-packages/reportlab/platypus/doctemplate.py", line 1274, in build
    BaseDocTemplate.build(self,flowables, canvasmaker=canvasmaker)
  File "/nix/store/n8dqidvwcpmjp64a4g59vfivydyx2674-python2.7-reportlab-3.5.19/lib/python2.7/site-packages/reportlab/platypus/doctemplate.py", line 1039, in build
    self.handle_flowable(flowables)
  File "/nix/store/n8dqidvwcpmjp64a4g59vfivydyx2674-python2.7-reportlab-3.5.19/lib/python2.7/site-packages/reportlab/platypus/doctemplate.py", line 894, in handle_flowable
    if frame.add(f, canv, trySplit=self.allowSplitting):
  File "/nix/store/n8dqidvwcpmjp64a4g59vfivydyx2674-python2.7-reportlab-3.5.19/lib/python2.7/site-packages/reportlab/platypus/frames.py", line 174, in _add
    w, h = flowable.wrap(aW, h)
  File "/nix/store/n8dqidvwcpmjp64a4g59vfivydyx2674-python2.7-reportlab-3.5.19/lib/python2.7/site-packages/reportlab/platypus/flowables.py", line 500, in wrap
    return self.drawWidth, self.drawHeight
  File "/nix/store/n8dqidvwcpmjp64a4g59vfivydyx2674-python2.7-reportlab-3.5.19/lib/python2.7/site-packages/reportlab/platypus/flowables.py", line 494, in __getattr__
    self._setup_inner()
  File "/nix/store/n8dqidvwcpmjp64a4g59vfivydyx2674-python2.7-reportlab-3.5.19/lib/python2.7/site-packages/reportlab/platypus/flowables.py", line 455, in _setup_inner
    img = self._img
  File "/nix/store/n8dqidvwcpmjp64a4g59vfivydyx2674-python2.7-reportlab-3.5.19/lib/python2.7/site-packages/reportlab/platypus/flowables.py", line 488, in __getattr__
    self._img = ImageReader(self._file)
  File "/nix/store/n8dqidvwcpmjp64a4g59vfivydyx2674-python2.7-reportlab-3.5.19/lib/python2.7/site-packages/reportlab/lib/utils.py", line 825, in __init__
    annotateException('\nfileName=%r identity=%s'%(fileName,self.identity()))
  File "/nix/store/n8dqidvwcpmjp64a4g59vfivydyx2674-python2.7-reportlab-3.5.19/lib/python2.7/site-packages/reportlab/lib/utils.py", line 1406, in annotateException
    rl_reraise(t,v,b)
  File "/nix/store/n8dqidvwcpmjp64a4g59vfivydyx2674-python2.7-reportlab-3.5.19/lib/python2.7/site-packages/reportlab/lib/utils.py", line 789, in __init__
    self.fp = open_for_read(fileName,'b')
  File "/nix/store/n8dqidvwcpmjp64a4g59vfivydyx2674-python2.7-reportlab-3.5.19/lib/python2.7/site-packages/reportlab/lib/utils.py", line 672, in open_for_read
    raise IOError('Cannot open resource "%s"' % name)
IOError: Cannot open resource "http://www.reportlab.com/rsrc/encryption.gif"
fileName='http://www.reportlab.com/rsrc/encryption.gif' identity=[ImageReader@0x7fffee6fb9d0 filename='http://www.reportlab.com/rsrc/encryption.gif']

----------------------------------------------------------------------
Ran 258 tests in 42.786s

FAILED (errors=1, skipped=4)
builder for '/nix/store/a3s99jpzi83742my00nfh212bz89k81x-python2.7-reportlab-3.5.19.drv' failed with exit code 1
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.37, NixOS, 19.09pre177651.aeb464dfd37 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(hyper): `"nixos-19.09pre170705.1233c8d9e9b"`
 - channels(root): `"nixos-19.09pre177651.aeb464dfd37"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60791
