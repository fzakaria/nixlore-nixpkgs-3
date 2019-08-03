From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Sat, 03 Aug 2019 12:53:51 +0000
Message-ID: <65802.c517922597@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-517922597
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `--cores 4` (though load spiking to 5-6 due to a bit other stuff I was doing) I got just a single error:
<pre>
**********************************************************************
File "/nix/store/xjvgrrzr766c2hrsxfjncavbdv7cfi6i-sage-src-8.8/src/sage/plot/plot3d/plot3d.py", line 111, in sage.plot.plot3d.plot3d
Failed example:
    plot3d(lambda x, y: x^2 + y^2, (-2,2), (-2,2), opacity=8/10)
Expected:
    Graphics3d Object
Got:
    doctest:warning
      File "/nix/store/g9yvdxvml050zhi769bzir0hhbcmjazs-sage-with-env-8.8/bin/sage-runtests", line 179, in <module>
        err = DC.run()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/control.py", line 1227, in run
        self.run_doctests()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/control.py", line 928, in run_doctests
        self.dispatcher.dispatch()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2018, in dispatch
        self.parallel_dispatch()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 1915, in parallel_dispatch
        w.start()  # This might take some time
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2201, in start
        super(DocTestWorker, self).start()
      File "/nix/store/9v0c8ain7p85lqxhwz1y91g7h8347jjr-python-2.7.16/lib/python2.7/multiprocessing/process.py", line 130, in start
        self._popen = Popen(self)
      File "/nix/store/9v0c8ain7p85lqxhwz1y91g7h8347jjr-python-2.7.16/lib/python2.7/multiprocessing/forking.py", line 126, in __init__
        code = process_obj._bootstrap()
      File "/nix/store/9v0c8ain7p85lqxhwz1y91g7h8347jjr-python-2.7.16/lib/python2.7/multiprocessing/process.py", line 267, in _bootstrap
        self.run()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2157, in run
        task(self.options, self.outtmpfile, msgpipe, self.result_queue)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2495, in __call__
        doctests, extras = self._run(runner, options, results)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2544, in _run
        result = runner.run(test)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 879, in run
        return self._run(test, compileflags, out)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 681, in _run
        self.compile_and_execute(example, compiler, test.globs)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 1113, in compile_and_execute
        exec(compiled, globs)
      File "<doctest sage.plot.plot3d.plot3d[27]>", line 1, in <module>
        plot3d(lambda x, y: x**Integer(2) + y**Integer(2), (-Integer(2),Integer(2)), (-Integer(2),Integer(2)), opacity=Integer(8)/Integer(10))
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 809, in displayhook
        plain_text, rich_output = self._rich_output_formatter(obj, dict())
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 625, in _rich_output_formatter
        rich_output = self._call_rich_repr(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 592, in _call_rich_repr
        RichReprWarning,
    :
    RichReprWarning: Exception in _rich_repr_ while displaying object: Jmol failed to create file '/build/sage-home/.sage/temp/localhost/32384/dir_8GwThj/preview.png', see '/build/sage-home/.sage/temp/localhost/32384/tmp_w5lTOF.txt' for details
    Graphics3d Object
**********************************************************************
</pre>
