From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Sat, 03 Aug 2019 10:46:30 +0000
Message-ID: <65802.c517915299@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-517915299
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have access to that 32-threaded machine ATM, so I tried the same with a 16-threaded one:
```
nix log -f . sage.tests | sed -n '/\*\*\*\*\*\*/,/\*\*\*\*\*\*/p'
```
<pre>
**********************************************************************
File "/nix/store/xjvgrrzr766c2hrsxfjncavbdv7cfi6i-sage-src-8.8/src/doc/en/prep/Quickstarts/Multivariable-Calculus.rst", line 123, in doc.en.prep.Quickstarts.Multivariable-Calculus
Failed example:
    plot_vector_field3d((x*cos(z),-y*cos(z),sin(z)), (x,0,pi), (y,0,pi), (z,0,pi),colors=['red','green','blue'])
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
      File "<doctest doc.en.prep.Quickstarts.Multivariable-Calculus[21]>", line 1, in <module>
        plot_vector_field3d((x*cos(z),-y*cos(z),sin(z)), (x,Integer(0),pi), (y,Integer(0),pi), (z,Integer(0),pi),colors=['red','green','blue'])
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 809, in displayhook
        plain_text, rich_output = self._rich_output_formatter(obj, dict())
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 625, in _rich_output_formatter
        rich_output = self._call_rich_repr(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 592, in _call_rich_repr
        RichReprWarning,
    :
    RichReprWarning: Exception in _rich_repr_ while displaying object: Jmol failed to create file '/build/sage-home/.sage/temp/localhost/1622/dir_UTCyaO/preview.png', see '/build/sage-home/.sage/temp/localhost/1622/tmp_AJ_aof.txt' for details
    Graphics3d Object
**********************************************************************
**********************************************************************
File "/nix/store/xjvgrrzr766c2hrsxfjncavbdv7cfi6i-sage-src-8.8/src/doc/en/thematic_tutorials/geometry/visualization.rst", line 37, in doc.en.thematic_tutorials.geometry.visualization
Failed example:
    Cube.render_wireframe()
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
      File "<doctest doc.en.thematic_tutorials.geometry.visualization[2]>", line 1, in <module>
        Cube.render_wireframe()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 809, in displayhook
        plain_text, rich_output = self._rich_output_formatter(obj, dict())
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 625, in _rich_output_formatter
        rich_output = self._call_rich_repr(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 592, in _call_rich_repr
        RichReprWarning,
    :
    RichReprWarning: Exception in _rich_repr_ while displaying object: Jmol failed to create file '/build/sage-home/.sage/temp/localhost/2703/dir_RKMhRD/preview.png', see '/build/sage-home/.sage/temp/localhost/2703/tmp_OjdnyP.txt' for details
    Graphics3d Object
**********************************************************************
**********************************************************************
File "/nix/store/xjvgrrzr766c2hrsxfjncavbdv7cfi6i-sage-src-8.8/src/sage/graphs/generic_graph.py", line 20678, in sage.graphs.generic_graph.GenericGraph.?
Failed example:
    G.show3d(vertex_size=0.03, edge_size=0.01, edge_size2=0.02, vertex_colors={(1,1,1): list(G)}, bgcolor=(0,0,0), color_by_label=True, iterations=200) # long time
Expected nothing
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
      File "<doctest sage.graphs.generic_graph.GenericGraph.?[4]>", line 1, in <module>
        G.show3d(vertex_size=RealNumber('0.03'), edge_size=RealNumber('0.01'), edge_size2=RealNumber('0.02'), vertex_colors={(Integer(1),Integer(1),Integer(1)): list(G)}, bgcolor=(Integer(0),Integer(0),Integer(0)), color_by_label=True, iterations=Integer(200)) # long time
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/graphs/generic_graph.py", line 20703, in show3d
        color_by_label=color_by_label, **kwds).show()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 835, in display_immediately
        plain_text, rich_output = self._rich_output_formatter(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 625, in _rich_output_formatter
        rich_output = self._call_rich_repr(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 592, in _call_rich_repr
        RichReprWarning,
    :
    RichReprWarning: Exception in _rich_repr_ while displaying object: Jmol failed to create file '/build/sage-home/.sage/temp/localhost/16641/dir_7Q6WYb/preview.png', see '/build/sage-home/.sage/temp/localhost/16641/tmp_hQFP_n.txt' for details
    Graphics3d Object
**********************************************************************
**********************************************************************
File "/nix/store/xjvgrrzr766c2hrsxfjncavbdv7cfi6i-sage-src-8.8/src/sage/plot/arrow.py", line 453, in sage.plot.arrow.arrow
Failed example:
    arrow((0,0,1), (1,1,1))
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
      File "<doctest sage.plot.arrow.arrow[1]>", line 1, in <module>
        arrow((Integer(0),Integer(0),Integer(1)), (Integer(1),Integer(1),Integer(1)))
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 809, in displayhook
        plain_text, rich_output = self._rich_output_formatter(obj, dict())
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 625, in _rich_output_formatter
        rich_output = self._call_rich_repr(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 592, in _call_rich_repr
        RichReprWarning,
    :
    RichReprWarning: Exception in _rich_repr_ while displaying object: Jmol failed to create file '/build/sage-home/.sage/temp/localhost/25862/dir_7CubaQ/preview.png', see '/build/sage-home/.sage/temp/localhost/25862/tmp_rVOXKM.txt' for details
    Graphics3d Object
**********************************************************************
**********************************************************************
File "/nix/store/xjvgrrzr766c2hrsxfjncavbdv7cfi6i-sage-src-8.8/src/sage/plot/plot3d/base.pyx", line 713, in sage.plot.plot3d.base.Graphics3d.rotateX
Failed example:
    G.show(aspect_ratio=1)
Exception raised:
    Traceback (most recent call last):
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 681, in _run
        self.compile_and_execute(example, compiler, test.globs)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 1113, in compile_and_execute
        exec(compiled, globs)
      File "<doctest sage.plot.plot3d.base.Graphics3d.rotateX[2]>", line 1, in <module>
        G.show(aspect_ratio=Integer(1))
      File "sage/plot/plot3d/base.pyx", line 1482, in sage.plot.plot3d.base.Graphics3d.show (build/cythonized/sage/plot/plot3d/base.c:19860)
        dm.display_immediately(self, **kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 836, in display_immediately
        self._backend.display_immediately(plain_text, rich_output)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/backend_doctest.py", line 212, in display_immediately
        self.validate(rich_output)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/backend_doctest.py", line 285, in validate
        assert rich_output.preview_png.get().startswith(b'\x89PNG')
    AssertionError
**********************************************************************
**********************************************************************
File "/nix/store/xjvgrrzr766c2hrsxfjncavbdv7cfi6i-sage-src-8.8/src/sage/plot/plot3d/implicit_plot3d.py", line 364, in sage.plot.plot3d.implicit_plot3d.implicit_plot3d
Failed example:
    implicit_plot3d(abs(x) + abs(y) + abs(z) - 1, (x,-1,1), (y,-1,1), (z,-1,1), color='olive')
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
      File "<doctest sage.plot.plot3d.implicit_plot3d.implicit_plot3d[55]>", line 1, in <module>
        implicit_plot3d(abs(x) + abs(y) + abs(z) - Integer(1), (x,-Integer(1),Integer(1)), (y,-Integer(1),Integer(1)), (z,-Integer(1),Integer(1)), color='olive')
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 809, in displayhook
        plain_text, rich_output = self._rich_output_formatter(obj, dict())
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 625, in _rich_output_formatter
        rich_output = self._call_rich_repr(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 592, in _call_rich_repr
        RichReprWarning,
    :
    RichReprWarning: Exception in _rich_repr_ while displaying object: Jmol failed to create file '/build/sage-home/.sage/temp/localhost/26848/dir_QW_B4g/preview.png', see '/build/sage-home/.sage/temp/localhost/26848/tmp_3Ee5B7.txt' for details
    Graphics3d Object
**********************************************************************
**********************************************************************
File "/nix/store/xjvgrrzr766c2hrsxfjncavbdv7cfi6i-sage-src-8.8/src/sage/plot/plot3d/parametric_plot3d.py", line 793, in sage.plot.plot3d.parametric_plot3d.?
Failed example:
    parametric_plot3d([u*cos(v), u*sin(v), u^2], (u,0,1), (v,0,2*pi+0.4), plot_points=[50,50])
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
      File "<doctest sage.plot.plot3d.parametric_plot3d.?[169]>", line 1, in <module>
        parametric_plot3d([u*cos(v), u*sin(v), u**Integer(2)], (u,Integer(0),Integer(1)), (v,Integer(0),Integer(2)*pi+RealNumber('0.4')), plot_points=[Integer(50),Integer(50)])
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 809, in displayhook
        plain_text, rich_output = self._rich_output_formatter(obj, dict())
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 625, in _rich_output_formatter
        rich_output = self._call_rich_repr(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 592, in _call_rich_repr
        RichReprWarning,
    :
    RichReprWarning: Exception in _rich_repr_ while displaying object: Jmol failed to create file '/build/sage-home/.sage/temp/localhost/27853/dir_mSoE0U/preview.png', see '/build/sage-home/.sage/temp/localhost/27853/tmp_Lo3ZqH.txt' for details
    Graphics3d Object
**********************************************************************
</pre>

I tried each of these in isolation (running at most two at once), each several times, but never reproduced a failure.

_Later I'll post results of further full attempt(s)._
